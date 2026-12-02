Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 538E7606A31A
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 07:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P7qbexM1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzFnsW95;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e7SPA/3n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8+lM2hfvng/X49pDnp2RuwnRzjm5ikO+OnHsIHwpNys=; b=P7qbexM1OGBLskT7Di16yB8l22
	scqE7BB46crx8NDqXwb/UMhuYeE+elwRkbkewrMM8308zopR8+oVLOW1I18HBmF9HTXsj9X2BH0og
	+KZc5P/DSFaknlhx7H36HGgZstMsnBEc1+ydOn+70rrhR1iW8KLDA3UTjhqCoDjR8r2K7JQRLUt8C
	EzZp4xC1qhXWF25ierdG7GeGgtIc6u7L+pcxfyXPAJ1reQmeJ3c1+OjdOkk9gHW9E45GoGOv7Mla6
	6N83drES3SukF8fe7OT1l/qvovPSp0O4H7d7he1WdjzDSrsybAqKdnqE1t9x9vJl9tapFB4uKld2g
	QWOmMZyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeoB-0000000AW5g-0JZO;
	Wed, 02 Dec 2026 07:31:19 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeo8-0000000AW5G-1nnT
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 07:31:17 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qC9G1566405
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 07:31:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3yfZl+VyC4K0TJmEi3IqsD4l+hjq3Rxg+fvJ9sVp6io=; b=RzFnsW95R0Q9yZ42
	T2clCEKOfH/X0o7rDe/wrwn4IX6f5YC0m4kahn5Bf4nUd7S+pvu3yILYCdYgOjh8
	CFhB85gGmsdpxgQ09V6+Nl/Pzo8kxgd3wWmJsCqODd/CUM7vmQqezw+o+zvfHJ5D
	BY0m3/PeML//tASfNGKiHjdBHgwEewsY3U7OTpUhoG3aQ22b3M/YYQqp5t2CbYRJ
	YR27VJa9zxpVpr49Y+K9r33EFBr8BWgfyiTc+TmpMLL4JSpktRN6C1fWdTgzper8
	8aeJ+5ba5cNp3AFm6X7T2zrkmoVCvN/8B3AR4hq09wqecGAguhuWron+oeV8bGhT
	KMcIdQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8aaag-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 07:31:15 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0381f07a0so132099715ad.1
        for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 23:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796196674; x=1796801474; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3yfZl+VyC4K0TJmEi3IqsD4l+hjq3Rxg+fvJ9sVp6io=;
        b=e7SPA/3n7srFK9NjQtUVuktnE27maOhDrj4yVjavuu7FCsl+LG7oKXAS6mWz2+l+9u
         AQhelQ8L0a1oc7cUiqEogTDY+C47A+Dspx8t+TJ95Cd9nf43XMqy0EDCczXbG8pAOL9p
         AnrzP96zD0OYl9spCB17iIR5sWB4IKWsT4ufK8EDa9NOe7/1ShqPcAY19CZYPsggsI5G
         fFDXpXOs/lMFyc6Vxgipj1tX2gMayRaVJdAdDwLERqVYQTHNqH1+YL10u+2mKQVD3Wqr
         cN9RV6ZCyvnkjOSc8Y+1M9STiM1Dj1q19HqkRFNDljlPZVM/0PfeJsjL6SmWJP9RIuk7
         WzaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196674; x=1796801474;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3yfZl+VyC4K0TJmEi3IqsD4l+hjq3Rxg+fvJ9sVp6io=;
        b=pwecOPqP9LA6z+A8q3exAzOrWvpQq21k8klQO3lW1eEM+k0V1su3eVh33eqCbUZkm8
         QBHFsiaU/9uKULvhs+SME8l3vHwYDH90U0sGxsMPxjIBkKfwP8geyGHvWjXEn0ZKDfsC
         24WewmZ6zPS2Vtu+wWTGlntkidYMF3Aur4CoE5urTNwFFVv6z+tsgovDxw+dIbwmCKDU
         NOd0uhqUaXmfMEQLSo/VgLuyUqW1Yy9OHGvylqPkuhxO+zNF+UJyyJlbDhysOVJLfEvL
         IqjzK/KvqiHRB2NkmfNk1wJ9ugAGZZ3IBnQ1fhfBtdYT8MWEwhg5fI1rtoxDhssNLU7Q
         yqZQ==
X-Forwarded-Encrypted: i=1; AL+hErGp1rOHrklpIRwVUhJRQYmCGo7ZbG2NHysy+m8scAuwUSI2i0ydjBgHKiZmJ6iu6uhzz7EoeeB7En4=@lists.infradead.org
X-Gm-Message-State: APuU4Z94wsgFF7Fw1sMl8/t8HE8Iso21GxOtkHsBrFXNAfIpiM8hSQkk
	FHbygxmoGhztwqf6HP1gzXvbsSeDztDicEuS/6we7NlnsgCKtpCAUptEU+dI7u5bBkPNJD10014
	clArTKg0qXB34+B/9p2BnAIdQdl6Uen4/caiG9bZ2yQeEK5kjETSJKgnLPbqDcx/dYp25
X-Gm-Gg: AZFdTZe4fjRvrpVsqsEiHqIw76zL8uZqBuDXD4PK/Utseb52Cd8NYXEXAZbTzK1cbKy
	7NugjIUXOSDeUnZ0julxatt4/OW7KzWaPhHmgkvrOy01KtgalVjoy+NhfJ5t0OechcMODqMsrBD
	4L6BqBgXbhQUQYPLzbVtq8Iuk4QeWxYLwP65i5ryF0RQZLk4Is8iY5HNmtvURtlAF+Yg6acxaEu
	utO31IN4jZIrNARoWhdH9wyJHUC0exIqXoutbVsQsYlN6zf9/MgJVnVOQ4CJ7d3CLaKEJZkzJxX
	p/59WmyBhbAIdDt/y3XsGEcmGZxvKSzDRxC+Gz/KxT9OgT0ZEddm63Bcxh9T+RC+LyYSXP/ECzA
	I47zy1WPJRUCzKHDQ+SJcXxUIrOW8C1IYTgUKFrCVylMdGCssoOjC+AnvugqhwasQ7ZMIHZxhMg
	==
X-Received: by 2002:a17:902:d2c7:b0:2f1:6bf0:af1f with SMTP id d9443c01a7336-2f16bf0b11emr34595405ad.12.1796196674322;
        Tue, 01 Dec 2026 23:31:14 -0800 (PST)
X-Received: by 2002:a17:902:d2c7:b0:2f1:6bf0:af1f with SMTP id d9443c01a7336-2f16bf0b11emr34595215ad.12.1796196673889;
        Tue, 01 Dec 2026 23:31:13 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0c1430b9bsm139476345ad.0.2026.12.01.23.31.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 23:31:13 -0800 (PST)
Message-ID: <c5c97731-4ee4-4f54-bb99-8fcf055ed30e@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:01:05 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/8] clk: qcom: gcc-glymur: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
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
 <20261127-usb-pcie-gdsc-suspend-v1-2-485a08ffdc6f@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261127-usb-pcie-gdsc-suspend-v1-2-485a08ffdc6f@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX7q0+BaiUtRjA
 KD/09jr2cfj6nIqV8xg5l+8hvWjL0sfc616/EvVKJZGYp0DeYI5l12J/iiqK7RyjZrvnIbdNKRI
 d2vPkBukfcAkv6f4eJJMzFB5uU+J8lo=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0fc943 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: 5k3FUmLJ0HKGxW6HUizGGYDTe7nUMlAf
X-Proofpoint-GUID: 5k3FUmLJ0HKGxW6HUizGGYDTe7nUMlAf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX0WMMkN8BDeX1
 8qCGon9tqHopzuOz9yNMyyuWfzsP2ZP8Qf/B/Byo0A16TR3c86gycIJB8CfMMrf0t74e8SsoFZQ
 hyYoEZ8aCisQXHndoZfykf8KNx+2BX1G6pqvP7RdUsuNyUjSwf/wDnjEo/QRZCkoenEcednAi6O
 oAlMdt7CXSQipHmPGQPo8F2pw/Mld+WU2FQ3EqY5kzuPXmyU1beRznQJ8OH9KooiFx+2k+Lm+Hp
 KEs/sGlcyJ69jhX+64kVe32sPcejJOVgS8mmGXzXb/6VwTDX/G1/1H2jKYcimqNPnjokiAgMPM2
 3EaQMUDfYIzzsDQ0ytlYCJb8i9eAB0+m8De6+q1E0L41QNu/dNg9opSq9+4wksRNHMvr52C4Rh+
 tAfyz2YM1SkRcafLphbCEnfH5SCcrCeAYn26XDjd9k5I/Uk/jftj4OV210aDNnEk98FlEDcAcx7
 kJ0KaRgj8RmzRIQ0Ycw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1011
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020029
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_233116_590489_97BF42F8 
X-CRM114-Status: GOOD (  11.58  )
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
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases. Also drop
> the PWRSTS_RET_ON flag for USB GDSC's.
> 
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gcc-glymur.c | 46 +++++++++++++++++++++++++++++++++----------
>  1 file changed, 36 insertions(+), 10 deletions(-)

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>

-- 
Thanks,
Taniya Das


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
