Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41796606A31F
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 16:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lRmMQlXT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVfGWvN1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=I2q6WdzZ2lVwxprTWDLjKm55PytJtWqe/RnNKtNgft0=; b=lRmMQlXTOOAXQQxFN5vr+DeKnc
	riYu5aXQQX9DBeawl5m2DnIk+yIiN7Saev1IDy4cOu16kf6VjKFDTF2G1HdKX6Upv1Zca13JmY9C3
	hhKyu4L6F5CbIvPYuvgDoV9wJgjbh+nl7r37hXGPLs/OD1GdjOi7is7Nu6Qtiphdo0z/2hEyf+EYx
	vtBfJjyqKY+t4OmNx1wP3xe1QZdWNiD2XQxuA+G2uTnC3u8ds9TUJUH4lvrYzxvR0ptYDTbqYG4h5
	H8L0R5hSj7Rgk3cqO+LHMumX0w/vh0iSA9m3OZHN+eL2NsFINEGTa0Y8VD5U4WwjygnigIZDHpJiE
	3Asdb3TQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgP6v-0000000DnZo-49Wt;
	Wed, 23 Dec 2026 16:22:42 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgP6v-0000000DnYw-0WUv
	for linux-phy@lists.infradead.org;
	Wed, 23 Dec 2026 16:22:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 54EB960E42;
	Wed, 23 Dec 2026 16:22:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2B711F000D9;
	Wed, 23 Dec 2026 16:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042960;
	bh=tb6dDSNP8+gbfgrYkQoxgiBYlcqhF9u9s62dy8t7aiQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AVfGWvN132AuY2oUCbRwVn/y2XggVPsFj99hJlM9a4ExdMns3B0RXk4n6GGeUkp9C
	 2kT22dN2y6lNoGpjoNxJfaCIcv5ZbT17ORm+6FAKtLRfE8RVgVd9MD/wyuvj7Mbxhs
	 ohdes69JFDnhOxbR5nFuG92/xx2AZRrSG8nzL+NVX3hlU32ggAaiGngXiae8+R6rcS
	 s/MwgIOY2S+XGla1Nse7qQG2uPCbUi6JRIZRcxhZdTRNi6POaSD0cZb5xljd2SAPZ4
	 1TDg8lFUQ7yB1yeF6peEJpmWr9R+q/xN4Tn4yb7hyZdV4EdyPL8j04yRSLDY2krMxh
	 zCQozgFYWeZuQ==
Date: Wed, 23 Dec 2026 21:52:33 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Prashanth K <prashanth.k@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Kishon Vijay Abraham I <kishon@kernel.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] Add the PM suspend/resume callbacks for qmp phys
Message-ID: <ayv1RIFBNmuT6_9z@debian>
References: <20261202100815.3144017-1-prashanth.k@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261202100815.3144017-1-prashanth.k@oss.qualcomm.com>
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMDIsIDIwMjYgYXQgMDM6Mzg6MTNQTSArMDUzMCwgUHJhc2hhbnRoIEsgd3Jv
dGU6Cj4gQ3VycmVudGx5IHRoZSBwaHkgY2xvY2tzIGFyZSBsZWZ0IE9OIGR1cmluZyBzeXN0ZW0g
c3VzcGVuZCwgdGhpcyBsZWFkaW5nIHRvCj4gcG93ZXIgbGVha2FnZXMuIFByZXZlbnQgdGhpcyBi
eSBkaXNhYmxpbmcgdGhlIHBoeSBjbG9ja3MgZHVyaW5nIFBNIHN1c3BlbmQuCj4gQWNoaWV2ZSB0
aGlzIGJ5IHJldXNpbmcgdGhlIFJUIHN1c3BlbmQvcmVzdW1lIGNhbGxiYWNrcyBmb3IgUE0gb3Bl
cmF0aW9ucy4KPiAKClJldmlld2VkLWJ5OiBNYW5pdmFubmFuIFNhZGhhc2l2YW0gPG1hbml2YW5u
YW4uc2FkaGFzaXZhbUBvc3MucXVhbGNvbW0uY29tPgoKLSBNYW5pCgotLSAK4K6u4K6j4K6/4K61
4K6j4K+N4K6j4K6p4K+NIOCumuCupOCuvuCumuCuv+CuteCuruCvjQoKLS0gCmxpbnV4LXBoeSBt
YWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
