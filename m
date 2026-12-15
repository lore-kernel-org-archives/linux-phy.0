Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93CFF606A32E
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 12:35:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bE9s3eg3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Be5rt1Ct;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXRhTb8H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qbceroyQMlzrphJMKWvc8Cx8twFccSBhNafOSDd4/Fc=; b=bE9s3eg3b5COH55DZ1aLt76usO
	4CryBla4rouaOB7mKuwZpWpb0iKL6R8Q2ceT5jxIwofe+RxufNaRd0SWjKj5c9WjgpzxQdwPpQvoj
	uJLqKIBTsPZIaIqL5JUiWYKjaPGKa0pz73W5eqXb2QakaUlpZzVKvOyFd9QWacXuap5LIGIppX5d0
	EojDNPHwmgmUdZVQq4Ea4jETyOQ4oIo+/hfLZi+hlIEpHw4sKWuXusnn4sJpPJ1nzuCE1BccOqdSX
	YaspieXI/3azbf8Km51DoEoqsaC8Htx3BYKCgMAL4GD3YaaAYil3eXskkNQWOzMnAdIGtd+gRhP7n
	3FTZw2dQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRl2-0000000AVhn-1RCb;
	Tue, 15 Dec 2026 12:35:52 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRl0-0000000AVgg-0203
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 12:35:51 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9Dvuu2763120
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 12:35:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=69l6DqigmS05FxVgit+kjl4k
	Ze9qfeDJMhQ1Uj1GAKM=; b=Be5rt1CtA0GllWlsko9JePV8HkTrEJFutFRxb4Iv
	UUwxKC8K4eAtYL/9TkL7UzZUcngBdVQiodAg91AtnULqbVm6xRgJvX3+PTQGtNh8
	yg5xL5IoSF/9Mf5ZP5YbovRh00OZFhk4t1ql3Km2ISoxITLEl7Kka7jsfimtuI03
	teG+qcDMCeRrgiaTWrgSTLpcNthdIl260YLiAjjMVrOOFanzke8jfyVblwREo0S2
	kS6W5JkRTO7zZs7xrL63ZRHGdxD4xZ0Y93S+DmEVTMh8Qe1YKBdLUNlTdyQMRnof
	rSALzUr7118wUjsdLOHt/C7M33LVBDqK85EMk7l0AW/vlQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbd20-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 12:35:48 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2ecff433dso417600137.2
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 04:35:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338148; x=1797942948; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=69l6DqigmS05FxVgit+kjl4kZe9qfeDJMhQ1Uj1GAKM=;
        b=XXRhTb8HjDb2HHI+GACpIpxgz8zOL1KuOSXACv67wdRgLZStbOYMt7zgudp8zANx08
         CgOjH6XBUUFXWXoQpn0+JYb02r3BcGeg07Fp82Wrr+2e9U56g4hLay0xSdEV3rCD+df7
         D7/X+X1ZeHBdyCt1IEgPJYCFQFwEge6dgNDEoHOYqLt0SLQOQ1pGY2ysV2MhMucam1tE
         JdNb7Q3VRcMwt1SxLd9LRNV39Bo1lFPazdDCTXz1eRvw4skzJCMDInq2wXUtxWfyL3iD
         D66E97Hfy1NZ3RTuoMZuOiidKeOW05Q3TLIPxyobcR4x3zMHPnvKgxzdMqS9+oUe8KW1
         CbZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338148; x=1797942948;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=69l6DqigmS05FxVgit+kjl4kZe9qfeDJMhQ1Uj1GAKM=;
        b=WSmAvS56SGd1O+neH6oMPPC9+wJoz0a09iEsSpVX19R504US1UZL40wbZ8+cS3VbjO
         Ntfrwdg+vGQZGXQ52PYRhRS+VLh+VKKfu6EwOR2FIwxBPl81saYt8wHpSNL7igE46wuJ
         zHNuWjb+MRs83N6wZ8hkr6wcsOKuDEh0WQRzk+/HwdKYib3YKd5rYuXhs8uJDEzQqYwi
         sj7HYNS2z5xbnrF7/tcWi0o6nz1HzScpbinsbCRAfm49NUSUA0njMuFxysRLBDn5YgBf
         VJPx00ZZe0snTy+7TjeMiQa5WIUHCsINKK+2ORU68vEz81SNOwDYyNAjLlPSxXcusE9y
         +zXA==
X-Forwarded-Encrypted: i=1; AL+hErGh6BOJ/sVtv7C6+ulfS15+mPCHSsB86aVlsb9DQMdovXEy5AQJ0DZuV4+sawyJ5VeY5mvqDJgxqyQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uEoQh2M29jK0kdPs/S5K7j6Ko7RVXtVJTqNYOKUIYZZe5bzL34g
	3ug7Fp7/lm5MuV8/JcMgawhRXaWLnj51MpmK1VhxouUKGB6wN2XRzS8q5Jv0YA97raV+dkWsmSr
	Pur+UrHha8EwSk37oQ4cChktsRBSDlZYBCDjCozozq9FnzG5t5rb4qoflewBrAnv+ZXJV
X-Gm-Gg: AZFdTZfs4VOirrNA5DcuNL+Fe+DvPFYFMQyezZux+LZG7j4XfNFFJlTdcd0kIxQ3ZIV
	IuGR9SKKYgHontwp4lDR7YWmcug5TixoILmZyrlZpuj4nKjjUWjLgggQiWqpEYNgWW/4j7JNcw1
	tUTHv+EufGVmp/t9ZqJoWj0WWshH52rX+9equSw+DA8heQf8UxRRAZd6m3BA2xrMKPSlaTLoXRc
	VTa5QBA9WsqbGSjmzrAdDRDKWJQb2lPXZEhPn37VNeHtWhX3kI5GuzJpOqU9vSbXlAnYIqtWxjz
	ak5pqwmrOC3KaKC4DVo718CGj5F2ZWtQA6TXQY7voi5NPBZAatnaGmwVcSNPfgs2QhiKHI8byv6
	LAM3bm9uo4bzLLzzNRpTTdBE8QjqFPFt4y7nqIl+o18DURBiohjsGNnZSejV6T9bsoKhIF5W8qw
	==
X-Received: by 2002:a05:6102:580e:b0:7cb:bc5e:7d9f with SMTP id ada2fe7eead31-7db8e184f43mr5104040137.11.1797338148162;
        Tue, 15 Dec 2026 04:35:48 -0800 (PST)
X-Received: by 2002:a05:6102:580e:b0:7cb:bc5e:7d9f with SMTP id ada2fe7eead31-7db8e184f43mr5104019137.11.1797338147577;
        Tue, 15 Dec 2026 04:35:47 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f66ccb7sm4189165f8f.58.2026.12.15.04.35.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:35:46 -0800 (PST)
Date: Tue, 15 Dec 2026 14:35:44 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-crypto@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 08/10] soc: qcom: socinfo: Add SXR2250P SoC ID
Message-ID: <msearr3ly5nobukljigwyhpfkl4umx5fwkusj3gcfd47l3skx4@kr24gczyivrc>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-8-43cdd5b695dd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261210-halliday-dts-v5-8-43cdd5b695dd@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX2c+GegrViDYg
 r/m/sNAF5xJOJJqZhsWD/ysloY6dhyrxdqqetR47AhjMBrpGcNij67Cw0QrDolLp0TI9B8eX4rH
 9g7Sw1GcL7CAIV8tCD+owpRz8lp7PdU=
X-Proofpoint-ORIG-GUID: o7HJuUREZHJdWIRtpe73K1YD0jbI2Jkf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX6q6jl/oNYKqf
 NqWoKsoa4efnt8x/qt1kINAZoOTxlTeSsP3hkfGG9CG5bLJDsKZZZEet4bsnHKSpKcFgGUbLcnu
 WpJ5eE7JsG6c3AFtzAbnoqTlYy46F5sCWn2AKAxWGXIflcmcgaqJQNvI1oqBUVk8gGoTw5Sx+xG
 XF0baVQtRGSlDoRIORZ9PQF54TybGi7VslgTuAgmsBi1O3AVD+QlP2WB8uGqiakrrw7PfEOfMrp
 77kjSxJAziUiVoq3BpHJ8V1cy0lfWqmEaIuYSk9ww3IYamKcrIpJKnWKVykb2g1I+EMQ/poHPC9
 WKFo5h6/sI++ZZZAXdYprcfuFf01nHNtNZF52UfIv+dUVhMSixMI+gED3zG4eh86sfwmJNqS+7J
 vlCHmxKTfznOow7gsdy1OxpWQDRpqA==
X-Proofpoint-GUID: o7HJuUREZHJdWIRtpe73K1YD0jbI2Jkf
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b213424 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LhRocqwud-vUSYytIowA:9 a=CjuIK1q_8ugA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0
 malwarescore=0 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_043550_160942_F949FFC6 
X-CRM114-Status: UNSURE (   9.88  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-10 14:20:48, Stanislav Aleksandrov wrote:
> Add the SoC ID for the Qualcomm SXR2250P (Snapdragon XR2+ Gen 2).
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
