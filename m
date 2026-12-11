Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2BE606A31A
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 11:13:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NRDMH4P/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Chqqez2a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pN2q+pMpjvkqKrl5VGVDIXN2Rzt/grLepH0ZwB4MFUQ=; b=NRDMH4P//PzHIGbNDA6XP4uqHJ
	st1Vwf62SHlHlh0ZGgV3Tmj1iqIwC081s5aYQD7+K9AFcDe7d5tpOE5d9aNFerAJfypjsNJWBVUlq
	u6sSHOlJg4XbbulNRCuKS6Km5S9w52GA47xlRGK2HzXbuGDTftJjZ0xtWogtrc3cUTvHWhZoAYVgC
	oWLs1JFlOikfFp9MFXT3dxKI15H0dOJL1gseCIwabf8ixk+oHbj0xFzSOcSrcU2i9jciE5Rm+c5YH
	Qd3CqzHYrp9He3sSiegC7zpBrDQTuAC0ibaEvCN0PnF47JCaU3LQv2SohcHdrc1ckRHPpvw6jY++N
	dpmFxQ9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyYm-00000000XEJ-1sZQ;
	Fri, 11 Dec 2026 11:13:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyYk-00000000XDp-2Pik
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 11:13:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EF44543925;
	Fri, 11 Dec 2026 11:13:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B9791F00A04;
	Fri, 11 Dec 2026 11:13:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987585;
	bh=mDLDroh/n6GRWk0Rv2iU0d4/wU2x2iKgV/cPAro/g/k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Chqqez2aSWJlftO0Xp8hejYc+HuC1sSM9wHUoR7GPNlr98sMssdJHmcRZj3NQZq+W
	 aP0WTXlOwafsL+YTRh1VyvVVmmfySxEODY/bfTyde3K3Rf2i5gCKb5QFHwcWpFYCOB
	 dnlXOsbWv2QHusB9dW4iSfLrdV8y5x6ngfKCTuueEalumrXy9Ru31NInKqaM5BKcBo
	 kuxx0OWRuvgLPzxt+m4hcN4wX6o+nZMbO38cFlvQwTxVmzGDhevPSIY20FUjKE/2w4
	 DL/MjK5PpdbjCvyCVnArBxWdxn8+O5RmLAbDwLT7hNPlFJPqWNqyJlwb80ecIf/DPe
	 rwucqedA20ELQ==
Message-ID: <sashiko-outbox-263235@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261211-nord-drv-dt-v5-3-e33a86730caa@oss.qualcomm.com>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
 <20261211-nord-drv-dt-v5-3-e33a86730caa@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 11:13:05 +0000
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IGRpc3Bs
YXkvbXNtOiBpbmFjY3VyYXRlIFNNODc1MCBEUFUgaW50ZXJmYWNlIGRlbHRhCiAgaW4gY29tbWl0
IGxvZwotLQoKY29tbWl0IGU2MTlmYWE4MDZjMDNhYjhlMTMxMTY1YTZlZWY5MTMxODdjYzg2ZWQK
QXV0aG9yOiBOYWJpZ2UgQWFsYSA8bmFiaWdlLmFhbGFAb3NzLnF1YWxjb21tLmNvbT4KCmR0LWJp
bmRpbmdzOiBkaXNwbGF5L21zbTogcWNvbSxzbTg2NTAtZHB1OiBBZGQgUXVhbGNvbW0gTm9yZCBT
b2MKClRoaXMgY29tbWl0IGFkZHMgdGhlIHFjb20sbm9yZC1kcHUgY29tcGF0aWJsZSBzdHJpbmcg
dG8gdGhlIFNNODY1MCBEUFUKZGV2aWNldHJlZSBiaW5kaW5nLgoKPiBBZGQgRFBVICh2MTIuMSkg
Zm9yIFF1YWxjb21tIE5vcmQgU29DIHdoaWNoIGhhcyBub3RpY2VhYmxlCj4gZGlmZmVyZW5jZXMg
YWdhaW5zdCBTTTg3NTAgKHYxMi4wKToKPiAgLSBBZGRlZCBhZGRpdGlvbmFsIERTUFAgYmxvY2tz
Cj4gIC0gQWRkZWQgSU5URl82LUlOVEZfMTAgYW5kIHJlbW92ZWQgSU5URl8xLElOVEZfMiBhbmQg
SU5GXzUKCltTZXZlcml0eTogTG93XQpJcyB0aGlzIGludGVyZmFjZSBkZWx0YSBhZ2FpbnN0IFNN
ODc1MCBhY2N1cmF0ZT8KCnNtODc1MF9pbnRmW10gaW4gZHJpdmVycy9ncHUvZHJtL21zbS9kaXNw
L2RwdTEvY2F0YWxvZy9kcHVfMTJfMF9zbTg3NTAuaApvbmx5IGRlZmluZXMgSU5URl8wIHRocm91
Z2ggSU5URl8zLCBzbyBTTTg3NTAgaGFzIG5vIElOVEZfNSAoYWxzbwptaXNzcGVsbGVkIGFzIElO
Rl81KSB0byByZW1vdmUuICBUaGUgTm9yZCBNRFNTIGJpbmRpbmcgYW5kIERQVSBjYXRhbG9nIGlu
CnRoaXMgc2VyaWVzIGFsc28gYWRkIElOVEZfNCBpbiBhZGRpdGlvbiB0byBJTlRGXzYgdGhyb3Vn
aCBJTlRGXzEwLCB3aGlsZQpyZW1vdmluZyBvbmx5IElOVEZfMSBhbmQgSU5URl8yLgoKLS0gClNh
c2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIx
MS1ub3JkLWRydi1kdC12NS0wLWUzM2E4NjczMGNhYUBvc3MucXVhbGNvbW0uY29tP3BhcnQ9MwoK
LS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcK
aHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
