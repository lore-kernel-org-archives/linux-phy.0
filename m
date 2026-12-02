Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B8F606A32C
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 07:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O+PLEi1x;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DH7SqDT/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X2PWuMgG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RYhDYNTauBNsC8QANyZGSI18rUxbk964bFHWy9s2Q/w=; b=O+PLEi1x+hlGW6ZTUya5TNXuwZ
	34ksscH+Wk1no6i2WTbTKuMfQ+BZFrC9qq4jKX7+3s6o8FmHGi2PqeDEbBBD3ZCcJd5GPyF++U0H4
	0kiDhbqOaa0uvP9jcpQX530gh3uzda9BtNCHOTWok8G544OGlsqZC2cAMd9YMIOtB4Gp5jx7PD8EY
	j+f8QhYHcCsmfjemcFs7JCCQRTzzrGZZhOX5kBmFpqSsqdDB4UqCV/U3oTdaEWGCEj+uGWfUMYx/r
	ZMH1JjGm+cltu3qJzztW/jH6LA5yFcMpTthmiyXI6+Of4Iko/U/6gQo8vQ7FJJ3CFj1Zhq6THMqo/
	m2IoEgkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYenY-0000000AVtp-2xB4;
	Wed, 02 Dec 2026 07:30:40 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYenW-0000000AVtI-3tg3
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 07:30:40 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26ouT9267563
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 07:30:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	smhvkvrsGJxBkfhxJVqWDlaNFQ8b6WeGls/qAhDIFOQ=; b=DH7SqDT/6dC2mG6V
	gK8l5HsX31xk8vSvRKRpRqUWVHcKqzYbGpt/fM3mrfsWIv3OIDvb+GCzOkacrJ7E
	fq7K6W2/dvws/vJDIH2szPBpPOgw9Od2iGKi+M+NcWarlntlKJ/76rvTMlKZPy3z
	T25mzA9cS1dyw5qNB2IsonfCwGfREXCyHshLzSl3CFmf6XlmGd6WR9qmBqAjkT+d
	HKjm/9RUaYRmHsk50NLcMU12v/nIFjTBCwYZrVFa8b9U1BA5nsz8hsZlAMVkY5cq
	r83d6ZfzRgXWDAG8ts2xSopTTGSFJI8g44C3sBgR7vBeDO5m26qNBQkTuJsOrVlp
	LjSt3Q==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax2qwe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 07:30:37 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b7614e9762so9110833b3a.2
        for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 23:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796196637; x=1796801437; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=smhvkvrsGJxBkfhxJVqWDlaNFQ8b6WeGls/qAhDIFOQ=;
        b=X2PWuMgGn+NsmLd4NrTDw8+4IX1VhSy8LPJ9P5RGpGBJlUKXzzk6g/6bDrVhRlCITd
         ct1TYYk1QLzbCKd6UfdwSRYDTCTYEtFx1wR7BWlkS4JYYb73ao2UsExdBAtAzS5t7R2o
         ADQZKypr1lZoHUK+cjbEniH8twQ60ChhyRUkWP1NiyGat3c4bm+7U/MKhdrRHsP58ORY
         45pvEmQdSsJ6Rl/Gt1ZS7SvbHVz2PMlmHApkk1TaI/+IxPSZzTwxaIG4nRZsb67UY7Iy
         aIacDNosWvO/R6C9H2Ti9BSiBuXqxs08M1fNkh9tuXBaWT21r9lPmHYwOhje9dO3zNRV
         PTDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196637; x=1796801437;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=smhvkvrsGJxBkfhxJVqWDlaNFQ8b6WeGls/qAhDIFOQ=;
        b=e2wtGZ0p6G4IPCymXXp9TBCiFOqNzyRkB8Z9IEaS4e9gr0YbgR5nQJX1BEcrJl81n8
         ub4UAGm9dwCgag7bWheSR9Ogk94stEf3ChigUw2UiS/dIKOpD4rMmZ32EfCh3gn9NQlu
         1VMrFsG2BUqgoPkSaojItpR4HBYZLtykTXIZICufmf844AwpQY3u1l/b99lyrFzid/QY
         I5BGbozZGqgINPEVNhgYrfBZ+fUH8TxtycIx54e7/4LKHvZCkw5txHMCCOhtQ249gS4V
         dJBnzuTZaA+CX2UBmfGlPauMjs1g7wfdFIqrHIzIZQjOHEzzCgIrMy34whTEBVm+Sncr
         kI9g==
X-Forwarded-Encrypted: i=1; AL+hErF+SSGuuxb9bRLqzIUX1p522TW3XgAP6X8607kGng6F3Bxnk+/RWK4dEpG+fpbF65Msz3me7Ec1Sxw=@lists.infradead.org
X-Gm-Message-State: APuU4Z+TIUFw1aLaoJ+9HScqmByJVmblgMPPj90UgKe2xdAovRUZSpgS
	aixfrsPvuPK1wi2tYTElwyGgBqrYwPd7wg1tGpAes3Jv/ex2s8L6Chs/HYwB4bjLPQCycA94zBI
	yGp3c0IzPQYn2ZooAnMDzvfrnP9/pzCHPD0j/zeVpJMPIBLQwj89uetXZ7TP/CAkhSxJc
X-Gm-Gg: AZFdTZdWTy6BAxtDxSR+43TPPu5dQZFXYMhKDFFnzPiXc6dRtMTW3i156qyPSlyTTb5
	Nqg7T6a4bztko7UN9QRXuGvF+w29MmiJoWfvCqDDurBfwj7cVe+U/gVoQ2DQ1jEP9oEl8YP/cea
	FxHKebtKpjhJeIVbTx31TsOKenHY1UyNZTSCIc4fSz/NL8nO6Omxjz6SnoBD6bDHbPGScin/lfr
	jq4Tl7uIICFLG2bQkt0f2caulnMiY9fG8+VPeMAKgB/RbTuSisjm/Qb4BlkJBR8SSTd0zypWgOG
	AxE2r1dpnVQ75iEj0H19u7qGAj9qeGrFbne2LW1SzqLdACaQAqUym4tm5TFkNVNsiI1oCczaMx8
	UcKMrNDZ0lk0sw1S1gYmpBXoyo/95ZvZaqjXJi6V2cFB5WsJCBl5HZM7CKauDcazcOsLHylD4Wg
	==
X-Received: by 2002:a05:6a00:1d93:b0:89a:5:92c1 with SMTP id d2e1a72fcca58-8c87d51b324mr35037060b3a.56.1796196637242;
        Tue, 01 Dec 2026 23:30:37 -0800 (PST)
X-Received: by 2002:a05:6a00:1d93:b0:89a:5:92c1 with SMTP id d2e1a72fcca58-8c87d51b324mr35037020b3a.56.1796196636791;
        Tue, 01 Dec 2026 23:30:36 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cc4eb26293sm17740206b3a.16.2026.12.01.23.30.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 23:30:36 -0800 (PST)
Message-ID: <cb1aef10-41fc-4d5c-96b8-6c4738bce194@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:00:27 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/8] clk: qcom: gdsc: Use GenPD hwmode to keep GDSC
 enabled across suspend
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org
References: <20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com>
 <20261127-usb-pcie-gdsc-suspend-v1-1-485a08ffdc6f@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261127-usb-pcie-gdsc-suspend-v1-1-485a08ffdc6f@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX41M38sK8vqr9
 PMOW2biuyRnQthKMWLPyhZtD8BYAQSrXK/aRScN7hboAahdMlwHvdyKXT4V9Qc9PPNQIyrWoh81
 7RWp+31LPqX6pjoVwh80NujdXMGaC9A=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0fc91d cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=MjB6iF4OtMoVdDMQ9_EA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: IRxlwHYqVTnI2ngcXTGQBqimn9LTOjhU
X-Proofpoint-ORIG-GUID: IRxlwHYqVTnI2ngcXTGQBqimn9LTOjhU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX/C7Y5QviQ+Rt
 GhR8BrIU42Jj7JLethP7ZZNUvqGoy5vdJ4bWhdY9hr1DXlZwuaam0Gjp8niBKkohDHI78FihDwv
 3Rg0ZXk6/TRNRdO85RC2A0GR7UxR7U61VJH0aGKgTdxNoaW2lyfZWopnBTl0GZstGLYZUxYvcpO
 CsmUcvvlYvLtnGoRm+3b3ZTYXRvRcw15dqWV5Rr9v1vK4ezd0eA8lJyAv9ySm5Vlj5kgwFvDQ5u
 /sDIrxxzkF72XR3i10feRCvH5eBns/KUg3499dNKzu015HIdpJP9wNcGbImPzxeZrXKJwERFzRE
 T6fVG86i1OGv6bXmQ02fSE9Y9glrChYj/j1kDVMzZi4bp3T1VOZq30Sx05mt3+dpKrnKyGC4c5V
 nUaMl1g8y/TxIWq4Ec5PR9HKD5Pl8ESj47nPA4yg0Uu9bBO9McjH9NVrQe9YhrH46p0JGq2C3/Z
 5Y+2nnO3TsySzN+Ah+A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1011 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020029
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_233038_978865_A09762CD 
X-CRM114-Status: GOOD (  12.80  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/27/2026 12:27 AM, Jagadeesh Kona wrote:
> USB and PCIe GDSCs need to remain enabled across system suspend for
> certain use cases, such as USB host mode and PCIe non-D3cold. These
> GDSCs currently use PWRSTS_RET_ON, which keeps them enabled after
> their first enable even when consumers no longer require them.
> 
> These GDSCs have a HW mechanism to stay enabled during suspend while
> allowing the parent voltage rails to turn off, with HW handling the
> parent transition to active voltage rails. Use the existing GenPD
> hwmode interface to let consumers dynamically request this behavior
> only when required, and clear it once no longer needed, allowing the
> GDSC to be powered off when unused.
> 
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gdsc.c | 21 +++++++++++++++++++++
>  drivers/clk/qcom/gdsc.h |  2 ++
>  2 files changed, 23 insertions(+)

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>

-- 
Thanks,
Taniya Das


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
