FROM nvidia/cuda:12.9.1-cudnn-runtime-ubuntu24.04

RUN apt-get update && apt-get install -y \
    wget \
    git \
    vim \
    sudo \
    build-essential
WORKDIR /opt

RUN wget https://github.com/conda-forge/miniforge/releases/download/25.3.1-0/Miniforge3-25.3.1-0-Linux-x86_64.sh && \
#RUN curl -L -O "https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-$(uname)-$(uname -m).sh" && \
    git clone https://github.com/RosettaCommons/foundry.git && \
    sh Miniforge3-25.3.1-0-Linux-x86_64.sh -b -p /opt/Miniforge && \    
    rm -r Miniforge3-25.3.1-0-Linux-x86_64.sh
    
ENV PATH /opt/Miniforge/bin:$PATH
WORKDIR /opt/foundry
RUN conda create -n rcfoundry python=3.12 -y && \
    conda init
    
SHELL ["conda", "run", "-n", "rcfoundry", "/bin/bash", "-c"]

RUN pip install rc-foundry[all] && \
    echo "conda activate rcfoundry" >> ~/.bashrc

ENV PATH $PATH:/opt/Miniforge/envs/rcfoundry/bin
