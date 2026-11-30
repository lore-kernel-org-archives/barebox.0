Delivery-date: Mon, 30 Nov 2026 14:46:11 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xY1hq-004t1a-2x
	for lore@lore.pengutronix.de;
	Mon, 30 Nov 2026 14:46:10 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 4557D205BAA
	for <lore@pengutronix.de>; Mon, 30 Nov 2026 14:46:06 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=dotXapod;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Dc6jQ8Kf;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796046366;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=dqmLJwtJ5WObh0SxOxoq1FneJnU7gu86n2yvsWuth4o=;
	b=dYT8Cl7u+H38e8ach35dIrX9h8QsDfsvu3NW2QcpaBiQjqJ5qTisyb0Icf+/Lm0ZQyHQjK
	v8oYdvCfRtoZ96aD6XxzDlb2h01SEP4fm4vyrrzI5TSz1kP1Wr9+L3zKgaL7pdn+4bZRzk
	EDW+Uc4ui5gNlvRDMYlmrM31bbrv2KuVUSKbyoYdyp6gSfgT7ad3DovIvjv45f90Hmjy9R
	5asAM789C48tOxb9nuOl3K3BD++mLY6buEdddyC/XSb2+z7Mj9MPM6Ox5qaS3UAU/xbaBV
	MuA8vF4IfsryQW+HjDDyIBQu3wExu1F/8yPaFtc9zY8KhkJRIKArpkknboiOVg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=dotXapod;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Dc6jQ8Kf;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796046366; a=rsa-sha256;
	cv=none;
	b=D5c/JmOmhdYq1Nd3jFld1kRxQKj9n+PDtL63ITI2lh6ZxESdZ1w1FycaFIUl16gW8IehN0
	0Lz9VvTwUhxeTh4NyranlE62uiBswhaYWga3sFL2RXS7kNHTNY+xGvUXlMSizubydloNdE
	V8td1ngBsHu+9DAwAOEymNSpFM++aKfozmJzHWFlci3ohDzXbQwcOhjoCW7KlN/PyK2jzZ
	lcZN8SLS+b8TfmkwGbcdb1HK1bsLTMnhM1YiGxImB67WcWimlpCZeBtCpZE4rTs4eWriGm
	8eQueb0ddmQehU5/sII8kpoMysP/NGFzszdw2dNAhOBqAq6kzOBb/Iu5Faek1Q==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dqmLJwtJ5WObh0SxOxoq1FneJnU7gu86n2yvsWuth4o=; b=dotXapodsQiSRUlfoxLpb5ssQm
	+G1NKyL80B5P0GqkhXaXKrcDz5TogSgEi+bjW+KWpMSB2OqxrThkNdjsvcizyGItaNsa+1VeUdbm7
	5X6QtgnnEzalSMOl9iQgoSf7p4Apv2k1ybulVI+owMNwE/a4Y4iiFBl8DP9rhz8aDuOytg68MnH6Q
	xsPMt9SGzgm4ERTmyfRrfxB2plOGaPJFQRBhCUC2uUoCCA46Q1ei94A5Y8PqtnbR9sAZAUx01ga+w
	ErwGQur2HcaLQ+asMg9sMGlySkd0bhCv4qC8skwVL8ilzvuPOKaGnp2dsepYqUzCY7iv7BZYYNcM2
	pRBqEB1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1gl-00000004lER-1PqL;
	Mon, 30 Nov 2026 13:45:03 +0000
Received: from mail-qt1-x829.google.com ([2607:f8b0:4864:20::829])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1gg-00000004lDI-2T99
	for barebox@lists.infradead.org;
	Mon, 30 Nov 2026 13:45:01 +0000
Received: by mail-qt1-x829.google.com with SMTP id d75a77b69052e-5366ae57896so107575271cf.3
        for <barebox@lists.infradead.org>; Mon, 30 Nov 2026 05:44:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046296; x=1796651096; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dqmLJwtJ5WObh0SxOxoq1FneJnU7gu86n2yvsWuth4o=;
        b=Dc6jQ8KfmPUiFLrxVGTu5xN3nqm9q1PU/OAK7Nh2hh+4PCjz7bOxoYWQ0379sFgvwc
         EmHPl38JpJnqDGZZRtVYMj/KTKJCNGFkwNqZc/SUvrtoYQE8A1yGBZYQnpe069BMKSbb
         95bCjRYcS4s0J2HqnGksouRpb74Dbl0ZfUXzFy/+j/mNsIdI1TIlVTr6o7MgTmm6f0Ti
         BHtnhnIfMCvEI4YtdGRkFzuY3gqnVSDDIJTlq88OW1c/xyFpKIt8c+ctMCvG+M7OjpYv
         7dY4YfvBRr0Wp1nwnpu1TEukxoEqzDCIp061TIL4cLYFA48tjoiQ5gf1CJR+QWDvU0sL
         gOqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046296; x=1796651096;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dqmLJwtJ5WObh0SxOxoq1FneJnU7gu86n2yvsWuth4o=;
        b=EbqfU7ou5A8J/gUlU+g6nb9W4IhFEb5i99I4HjkEZVpHhGnY0WkVzw96Vsrf6yIdzu
         kq8G73yGd/XUFya023I4sB21LVG4rlAvKKnTWE/lG/bhlC2MQSQ6afA57M64u9rfwYiB
         Nng7U7Sd4nFwHlTXEI25cNjkLDCiu+XQxwT5SYz34QXnTCov3+uK0aNdaBN/x7zpf3mS
         gxRAahevOQuAldG42FQUAyXy1EUsdf62KYJPsIdsGoerGFU3/gpOWGpBYICJNnD5UwC8
         ixGa+1ryV2+RvjDcigZ3hGlBPrTtMBcZN/Mm+j6G79ejkeZ8tvErVDhmYqNUs5F5TR43
         +ZaQ==
X-Gm-Message-State: APuU4Z9kaHPor+vhEHX6V8uQMhC9NMp9IGO6MkJ67shDT02nWyTN32dt
	ERxJxWzeBOAnJdp3+7zn+OBv+4dfUOrGMQNxG6GVg6kQZ95J75lDG5JHBqBY4KXC
X-Gm-Gg: AZFdTZe6ruGZakkjbJRyEX37o9BWW120lUgRjC1b92Az/FASoM1WRNhGJKcNryJbCCg
	v0Hnk0E1PPeo6mCqfd1fEG64KEs/YKmxjsPJX2yv222D6N2H7xiIRs+a7CqPk+rHp8pAA++IZIN
	5QU2HwsMZDoBp+J9eHLHas/eyOo0ShoEsgYZ4LTTzHkkI6jAt0lkfa5LIdp4ojjQTe3BK7+iLLg
	b3byJzECBTkAoIVxy7P3MlZXZcvYeORd/Fr6lyR840C5apHjx278wFdP8DlZuYqX/X8VLcFcyUc
	sF4TK+xWsmoCnj1KcbbzqEEzuM09evNWwjwZ9MYQmkKiUVIhltsXTGOHv2pi/zMw4FNVjgAaPwX
	1E6CzsmyMNOPbOA+aOY0k1166g0PvCE1eWSRR37jaSkd/S6EnPl0WQKGnonwXHYGFZlXLrzI3e9
	FqoC6WFnKAzxpGBkHxdObIHwjHfxK/KqudDKBLtS6YdVjAvQUCJpm5I1Es2HQ8VL6HE8jkxcnLs
	3/E4jUV3DJqoBGyrMHgJgbr31e+FPEGw78N08IXdStO30fUiKL8WotfDGbsUeAJqhcuG7wO1Zox
	jwuuFB1hI7ae8mRsZiQehICd9nHKu9wLST45wRJGGPefb1A/vTtdjmw=
X-Received: by 2002:a05:622a:1a8e:b0:53e:35dc:9bcb with SMTP id d75a77b69052e-55d76ac60a9mr740747431cf.61.1796046296024;
        Mon, 30 Nov 2026 05:44:56 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78880604sm284149131cf.24.2026.11.30.05.44.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:44:55 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH] mtd: mtdraw: fix return type of erase stub
Date: Mon, 30 Nov 2026 16:44:47 +0300
Message-ID: <20261130134447.892879-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_054458_654774_F50D0C69 
X-CRM114-Status: GOOD (  11.36  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  When CONFIG_MTD_WRITE is disabled, mtdraw_erase() is provided
    as a stub that is assigned to struct cdev_operations::erase, which expects
    an int return value. The stub was declared as returning ssize_t [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2607:f8b0:4864:20:0:0:0:829 listed in]
                             [list.dnswl.org]
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Stat-Signature: cocnkeidmuritb8sznzidh3hcgxd5paf
X-Spamd-Result: default: False [-7.41 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	KNOWN_LIST_ID(-1.00)[barebox.lists.infradead.org];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_COUNT_THREE(0.00)[4];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2607:f8b0:4864:20::829:received];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	MID_RHS_MATCH_FROM(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FREEMAIL_CC(0.00)[gmail.com];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_RCPT(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 4557D205BAA

When CONFIG_MTD_WRITE is disabled, mtdraw_erase() is provided as a stub
that is assigned to struct cdev_operations::erase, which expects an int
return value. The stub was declared as returning ssize_t, which makes the
assignment of the function pointer incompatible:

  drivers/mtd/mtdraw.c:274:26: error: initialization of
  'int (*)(struct cdev *, loff_t,  loff_t)' from incompatible pointer
  type 'ssize_t (*)(struct cdev *, loff_t,  loff_t)' [-Werror=
  incompatible-pointer-types]

Return int like the real implementation does.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/mtd/mtdraw.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/mtdraw.c b/drivers/mtd/mtdraw.c
index b284d92ed3..5f453ed71a 100644
--- a/drivers/mtd/mtdraw.c
+++ b/drivers/mtd/mtdraw.c
@@ -271,7 +271,7 @@ static ssize_t mtdraw_write(struct cdev *cdev, const void *buf, size_t count,
 {
 	return 0;
 }
-static ssize_t mtdraw_erase(struct cdev *cdev, loff_t count, loff_t offset)
+static int mtdraw_erase(struct cdev *cdev, loff_t count, loff_t offset)
 {
 	return 0;
 }
-- 
2.56.1



